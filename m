From: "rokk4" <rokk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Sun, 22 May 2022 18:08:30 +0000
Message-ID: <111852.c1133946222@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1133946222
X-GitHub-Login: rokk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just want to add that I believe you can disable this behavior by instructing the docker daemon not to manage iptables.
> 
> This can be done by passing the following arguments to `dockerd`:
> 
> ```
>       --iptables                              Enable addition of iptables rules (default true)
>       --ip6tables                            Enable addition of ip6tables rules (default false)
> ```
> 
> In a `configuration.nix` file it can be set as follows:
> 
> ```
> virtualisation.docker.extraOptions = ''--iptables=false --ip6tables=false';
> ```
> 
> You can verify the additional flags have been passed via `ssystemctl status docker | grep "libexec/docker/dockerd"`
> 
> You may need to flush iptables rules to see this take effect, I believe that can be achieved by restarting. There may be another way to flush the rules without restarting but I'm not sure how to do this in NixOS.
> 
> More info at:
> 
> https://docs.docker.com/network/iptables/#prevent-docker-from-manipulating-iptables

No, this can fup container communcations, e.g. no internet/dns inside containers.
@egasimus solution is correct.
