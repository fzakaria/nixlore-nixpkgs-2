From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: switch to cmake build
Date: Fri, 08 Sep 2023 13:43:12 +0000
Message-ID: <254028.c1711695145@nixpkgs.nixlore.dev>
In-Reply-To: <254028@nixpkgs.nixlore.dev>
References: <254028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254028#issuecomment-1711695145
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review lists some packages broken due to changed include paths. I will try adapt them.

EDIT: The reason seems to be that the cmake files are now correctly found by other derivations but the cmake files list the `include` directories of the `hdf5.dev` output, while the cmake files are part of the `hdf.out` output. @markuskowa what is the best solution here? 

  * Install the cmake files in the `dev` output? (How would you do this?)
  * Remove splitting in two outputs?
  * Editing all derivations to include the `hdf5.dev` output as required?
  * ...?
