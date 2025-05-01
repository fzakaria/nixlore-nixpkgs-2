From: "ulic-youthlic" <ulic-youthlic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Thu, 01 May 2025 03:37:14 +0000
Message-ID: <198655.c2844007222@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-2844007222
X-GitHub-Login: ulic-youthlic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While making everything a list certainly works, it also makes module merging completely useless. For example, merging two
> 
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> 
> results in
> 
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> 
> instead of
> 
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)" "it tastes nice :)"
> }
> 
> I would rather want something less generic than something useless

to avoid this, must make sure the top-level is also a list, like:
```nix
[
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
thermal-paste "NT-H1" amount="3.5g" {
    description "it tastes nice :)"
}
]
```
thus the module system won't merge them, but treats them as two nodes. This also better aligns with KDL's syntax format.
