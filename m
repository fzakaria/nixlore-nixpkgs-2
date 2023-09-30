From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 6.4 -> 6.5
Date: Sat, 30 Sep 2023 10:15:22 +0000
Message-ID: <252587.c1741733002@nixpkgs.nixlore.dev>
In-Reply-To: <252587@nixpkgs.nixlore.dev>
References: <252587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252587#issuecomment-1741733002
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure says that flexible arrays are attempted to be used in the middle of the struct:
```
/nix/store/y8wfrgk7br5rfz4221lfb9v8w3n0cnyd-glibc-2.37-8-dev/include/linux/if_packet.h:24:17: error: flexible array member 'sockaddr_ll::<unnamed union>::<unnamed struct>::sll_addr_flex' not at end of 'struct packet_info_t'
   24 |                 __DECLARE_FLEX_ARRAY(unsigned char, sll_addr_flex);
      |                 ^~~~~~~~~~~~~~~~~~~~
```
Which seems to be true for `packet_info_t` in `udp2raw`: https://github.com/wangyu-/udp2raw/blob/bc8bd8c2f8434e790defaa69890c9c2c8c1fadd2/network.h#L229

The twist is that it's conditional code:
```
...
#ifdef UDP2RAW_LINUX
    sockaddr_ll addr_ll;
#endif

    i32_t data_len;
```
There are 2 `socladdr_ll` definitions:

`glibc` one (non-flexible):
```
struct sockaddr_ll
  {
    unsigned short int sll_family;
    unsigned short int sll_protocol;
    int sll_ifindex;
    unsigned short int sll_hatype;
    unsigned char sll_pkttype;
    unsigned char sll_halen;
    unsigned char sll_addr[8];
  };
```
and `linuxHeaders` one (flexible):
```
struct sockaddr_ll {
        unsigned short  sll_family;
        __be16          sll_protocol;
        int             sll_ifindex;
        unsigned short  sll_hatype;
        unsigned char   sll_pkttype;
        unsigned char   sll_halen;
        union {
                unsigned char   sll_addr[8];
                /* Actual length is in sll_halen. */
                __DECLARE_FLEX_ARRAY(unsigned char, sll_addr_flex);
        };
};
```
Flexible field added in https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/diff/?id=a0ade8404c3bc2bf2631cb0f20d372eed22d9d96

I think the intent of the change was not to change struct from fixed-size to flexible size. Might be considered a kernel bug?  @q2ven WDYT?
