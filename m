From: "sekunho" <sekunho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nsncd: 23.05 regression compared to 22.11
Date: Sun, 06 Aug 2023 13:06:22 +0000
Message-ID: <218813.c1666854144@nixpkgs.nixlore.dev>
In-Reply-To: <218813@nixpkgs.nixlore.dev>
References: <218813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218813#issuecomment-1666854144
X-GitHub-Login: sekunho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I also got bitten by this. It works for 22.11 but not 23.05, and I can reproduce it consistently:

1. Create a NixOS 23.05 image with `nixos-generators` (flakes), have its input's `nixpkgs` point to `nixos-23.05`, and upload it on GCP.
2. Create a VM with said image following the steps here https://nixos.wiki/wiki/Install_NixOS_on_GCE under the _Create a VM instance_ section. I also added the `enable-oslogin` `TRUE` metadata part.
3. SSH into the VM once ready using the gcloud CLI
4. `sudo -i` produces the same error message as OP did

I ran `dmesg` after that, and it seems to be related with nsncd cause I saw a bunch of its segfaults which seems correlated to the number of times I ran `sudo -i`.

If you were to switch the first step to point to `nixos-22.11`, I can `sudo -i` just fine:

```
[user@host:~]$ sudo -i

[root@host:~]# 
```

If anyone could advise me what logs to post here, and exactly how to get them, I'd be happy to. :smile:
