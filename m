From: "srfsh" <srfsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virsh cannot start default network due to iptables error
Date: Tue, 04 Feb 2025 16:46:46 +0000
Message-ID: <223594.c2634523328@nixpkgs.nixlore.dev>
In-Reply-To: <223594@nixpkgs.nixlore.dev>
References: <223594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223594#issuecomment-2634523328
X-GitHub-Login: srfsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that setting `security.lockKernelModules` to false fixes the issue. This is set to true by including the hardening profile. 
 
Before I rebooted into my new generation with `security.lockKernelModules` set to false, I had saved the output of `lsmod`. This is to compare it against what I might get when the new system has booted with loadable modules.

Right after I have booted, I got the difference of:
- nf_nat
- nft_chain_nat
- overlay
- snd_hrtimer
- snd_seq
- snd_seq_dummy
- xfrm_algo
- xfrm_user
- xt_addrtype
- xt_MASQUERADE

When I had ran the famous `virsh net-start default` that's been on the internet, I got:
- ipt_REJECT
- nf_reject_ipv4
- xt_CHECKSUM

And finally, when I started the vm, I got these:
- vhost
- vhost_iotlb
- vhost_net

I don't have the time and intention to test which of these contribute to the issue right now. I just needed to test something quick in a vm, and I'm okay with turning loadable kernels off for a while until I am done. I hope this is useful to anyone on the far corners of the internetz.
