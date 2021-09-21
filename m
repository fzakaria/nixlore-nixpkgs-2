From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Tue, 21 Sep 2021 09:48:08 +0000
Message-ID: <128749.c923815718@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-923815718
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your work on this!

I've tested again and here is the thing that works for me
```
{ nodePackages, fetchFromGitHub }: 

nodePackages.fetchNodeModules {
  name = "bgp-node-modules";
  src = fetchFromGitHub {
    owner = "nttgin";
    repo = "BGPalerter";
    rev = "v1.28.1";
    sha256 = "sha256-Y0atkJfZxjUOGPQ3goXS/YD5SsX9ZjpbM0Nc5IuaFP4=";
  };

  makeTarball = false;
  sha256 = "sha256-/x8XwHxIEYS3IxEuk1jp1wYyJIV11DdSXUU+DCkrQ1g=";
}
```

(just to confirm if we still have a different hash on different platforms)
(the closure size seems to be 30 mb, so not that much).

The good news is that the bug of the disappearing path after building is gone with this new update.

I think the main point is to figure out if the hash is still different on different platforms. If it is, what to do about it.

There are a couple of additional nits
- using `mktemp` instead of `/tmp`
- perhaps defaulting production to false ? I was thinking that most people wanting to use node_modules are going to use those to build something and so including dev modules seems the default to me.


@roberth I like the idea. People could generate their own node-packages to test when adding a package. When they are confident it works, they just commit the result of the expression, and then weekly the version update can be run. There might still be some hiccups, but it could be a short term solution. I think it would just be a matter of documenting the workflow properly.
