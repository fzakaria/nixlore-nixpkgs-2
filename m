From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: init at 11.5.0
Date: Tue, 10 Oct 2023 18:28:16 +0000
Message-ID: <260246.c1755999049@nixpkgs.nixlore.dev>
In-Reply-To: <260246@nixpkgs.nixlore.dev>
References: <260246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260246#issuecomment-1755999049
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this use the new by-name hierarchy instead of the old?

Thanks for the pointer!

I've changed it for now to use the new hierarchy (I also still have the original still laying around, of course!), the packages also do build as such. One problem is just that this uses `buildMozillaMach` and the Firefox wrapper itself, which are still under the old hierarchy.
This causes the `nixpkgs-check-by-name` tool to error out:
```
pkgs/by-name/fl/floorp: File package.nix at line 7 contains the path expression "../../../applications/networking/browsers/firefox/wrapper.nix" which may point outside the directory of that package.
```
Is there a solution to this I'm not aware of too? Or do we _have_ to use the old style for now?
