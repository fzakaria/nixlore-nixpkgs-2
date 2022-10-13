From: "rien" <rien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Jetbrains plugins
Date: Thu, 13 Oct 2022 08:39:53 +0000
Message-ID: <191341.c1277250839@nixpkgs.nixlore.dev>
In-Reply-To: <191341@nixpkgs.nixlore.dev>
References: <191341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191341#issuecomment-1277250839
X-GitHub-Login: rien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would that interface get the hash of the api response? Would there be a way to make nix ignore impure derivations if its only dependency is content addressed? As long as updating plugins/adding new plugins isn't too hard, I think the plugin list would work.

I think this is usually done by creating an `update`-script which would generate pure input-url's (+ their hashes) to use with `fetchUrl`. So the first step (`getUrl`) would have to be done by that script.
