From: "p-rhyme" <p-rhyme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virsh cannot start default network due to iptables error
Date: Fri, 28 Apr 2023 18:46:53 +0000
Message-ID: <223594.c1527956398@nixpkgs.nixlore.dev>
In-Reply-To: <223594@nixpkgs.nixlore.dev>
References: <223594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223594#issuecomment-1527956398
X-GitHub-Login: p-rhyme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stumbled across this myself recently, you likely enabled `security.lockKernelModules` which prevented the required modules from being loaded. After doing a diff of the lsmod output when I encountered the error and the lsmod output after disabling module locking I found that the following modules were loaded only when module locking was disabled:

**!! Note that in this list I have `edac_mce_amd`, if you are on an intel platform or perhaps some other cpu architecture you'll probably want to get the list of required modules yourself using the method I described above !!** 

`"evdev" "nf" "nf_nat" "nft_chain_nat" "nf_ct" "xt_conntrack" "nf_conntrack" "xt_CHECKSUM" "xt_MASQUERADE" "ipt_REJECT" "nf_reject_ipv4" "snd_hnd_core" "snd" "udp_diag" "edac_mce_amd" "edac_core" "syscopyarea" "ip6_tables" "vhost" "vhost_net" "vhost_iotlb" "xhci_pci"`

Do note that you could shorten this list considerably if you only loaded what you *really* needed, I used a fedora VM as my test as I had the .iso handy, though if you're doing a more minimal setup (eg. server) you could probably get away with not having some of these loaded. _(Though I haven't tested this, so I may also be wrong)_
