From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Thu, 07 Sep 2023 02:45:16 +0000
Message-ID: <225513.c1709397024@nixpkgs.nixlore.dev>
In-Reply-To: <225513@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#issuecomment-1709397024
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, the julia.withPackages ["TempestSDR"] failure is because one of its dependencies, GLMakie, fails to fetch Nix hashes upstream in https://github.com/codedownio/General. This appears to be because one of the revisions in its Versions.toml does not exist in its git repo.

I noticed GLMakie uses the `subdir` field to specify that it exists in a subdirectory of the overall GLMakie monorepo. I found `NDTensors` also uses this feature and seems to fail in the same way.   I was going to suggest that seems like maybe the issue more specifically is that `registry2nix` doesn't currently properly handle the case where `Package.toml` specifies a `subdir`.  However, I've since found many counter examples where a `subdir` appears to be handled correctly so it seems more subtle than just that.  Commenting anyways because perhaps having the second example of `NDTensors` will be helpful for narrowing down the bug. 

Editing to add that I noticed another commonality - both `GLMakie` and `NDTensors` were at one time in their own repos, and then were added as subdirectories of a larger monorepo.  I don't know how Julia's `pkg` logic works this out, but I suspect versions before a certain point need to be pulled from the previous repo which is archived - and which would explain the 'missing commits'
