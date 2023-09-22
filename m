From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling 'xmr-stak' service results in build error
Date: Fri, 22 Sep 2023 16:27:54 +0000
Message-ID: <256703.c1731707670@nixpkgs.nixlore.dev>
In-Reply-To: <256703@nixpkgs.nixlore.dev>
References: <256703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256703#issuecomment-1731707670
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error tells you that something passes `cudaSupport` parameter to `xmr-stak`. That parameter does not exist there. I removed the parameter in a5ce71d4e8cbe1d3311aeddc86a8d847989d6099 when noticed it was broken for a while.

`nixos/modules/services/misc/xmr-stak.nix` is still passing the option. Let's remove it as well. Meanwhile try to disable the option explicitly as:

```nix
services.xmr-stak.cudaSupport.enable = false;
```
