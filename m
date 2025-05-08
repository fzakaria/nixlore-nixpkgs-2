From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: request: `pkgs.formats.kdl` to support applications adopting KDL config language
Date: Thu, 08 May 2025 16:49:50 +0000
Message-ID: <198655.c2863691707@nixpkgs.nixlore.dev>
In-Reply-To: <198655@nixpkgs.nixlore.dev>
References: <198655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198655#issuecomment-2863691707
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While making everything a list certainly works, it also makes module merging completely useless. For example, merging two
> 
> ```kdl
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> ```
> 
> results in
> 
> ```kdl
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)"
> }
> ```
> 
> instead of
> 
> ```kdl
> thermal-paste "NT-H1" amount="3.5g" {
>     description "it tastes nice :)" "it tastes nice :)"
> }
> ```
> 
> I would rather want something less generic than something useless

I do wonder if this case can be potentially addressed by marking one (or more) properties/arguments as "unique" in the eyes of the module system, so that two nodes sharing the same properties can be safely merged together. We would certainly need to write a custom merge function for the type anyway, so this shouldn't be a big deal.
