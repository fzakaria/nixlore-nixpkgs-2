From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problems with wireshark package
Date: Fri, 05 May 2023 20:50:30 +0000
Message-ID: <227512.c1536766274@nixpkgs.nixlore.dev>
In-Reply-To: <227512@nixpkgs.nixlore.dev>
References: <227512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227512#issuecomment-1536766274
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, please open one issue per problem. Otherwise, it is difficult to see what is resolved and what is not.

Second, please do not open upstream issues unless you are sure this is caused by upstream. In this case, you got it right but NixOS is idiosyncratic and we do not want to bother upstreams with issues that we caused.

> Warnings during build:

This is because you have installed two conflicting Wireshark versions versions:

> 1a. `programs.wireshark.enable = true;`
> 1b. `enviroment.systemPackages = with pkgs; [ wireshark ];`

The wireshark module will install `wireshark-cli` unless you override it:

https://github.com/NixOS/nixpkgs/blob/d5aae50e567db2d2f35293907a2285ef09df07dc/nixos/modules/programs/wireshark.nix#L31

You can change the installed package with `programs.wireshark.package` option.
