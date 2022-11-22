From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Tue, 22 Nov 2022 18:17:45 +0000
Message-ID: <201798.c1324073628@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1324073628
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, author of the Python dependencies in Sapling's setup.py here. I can provide some context about the current implementation:
> 
> * Internal build environment does not have pip, or Internal network access to pypi.org. The logic needs to work both internally and externally.
> * On Windows, we want to zip all (pure) dependencies to `pythonXY.zip`. We found that importing from many small files is slower than importing from a single zip on Windows. This might require some "low-level" access to the dependencies.
> * There are generated dependencies. For example, generate edenfs Thrift types in Python. This is not used in the current release of Sapling though.
> 
> I'm not an expert in the Python dependency management world and haven't fully explored choices like poetry and others. If there is a format to declare the dependencies (requirements.txt?) more formally, I think we can support that.
> 
> Note we also have native dependencies. I wonder if something like a check-in `default.nix` in Sapling with `buildInputs` specifying nix dependencies would be helpful. If this sounds good then PRs are welcome. While I don't feel confident writing the initial `.nix`, I think we can probably maintain it and use a GitHub workflow keeping it build (if the build is not fragile).

@quark-zju Thanks for the context! So the zip files built by setup.py are not needed unless it's the Windows build? Snooping in the deb they are there, but if they're not needed for the Unix builds we can filter them out in this package derivation.

Regarding your last comment about checking in something to Sapling upstream - this could be a Nix Flake (which is like a module/crate/etc in the Nix ecosystem).
