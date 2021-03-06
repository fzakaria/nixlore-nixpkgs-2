From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 06 Mar 2021 21:08:40 +0000
Message-ID: <115246.c792054865@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-792054865
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no idea how much time it takes to build ocaml packages. With Python we also do not build packages for all interpreters because of the resources it takes. The Python set is significantly larger though, and many packages are used within Nixpkgs as well. How long does it take to build the whole ocaml set on say a quad core machine? Be reasonable.

Building the entire `ocamlPackages_4_11` set (which is probably the largest ocamlPackages set not built by hydra) takes 40 minutes on an i7-2600, a 2011 quad core processor.

> There is a difference between building only the compilers, and building the entire package sets. Building the compilers seems more reasonable.
 
I know, but additionally maintaining these package sets becomes easier if we have some kind of CI, i. e. Hydra and ofborg. Therefore I've opened this PR in this form describing the ideal situation since I just don't know how much resources we can / want to allocate additionally for building OCaml.

Building the compilers and some additional sets to the default one sounds good to me as well, as the older sets probably don't see much use anyways.
