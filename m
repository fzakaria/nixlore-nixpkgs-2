From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-extensions.matklad.rust-analyzer 0.2.384 out of date, missing security updates
Date: Mon, 21 Mar 2022 05:21:25 +0000
Message-ID: <162010.c1073496572@nixpkgs.nixlore.dev>
In-Reply-To: <162010@nixpkgs.nixlore.dev>
References: <162010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162010#issuecomment-1073496572
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I think happened here is that in https://github.com/NixOS/nixpkgs/pull/150775 the parts of the `rust-analyzer` package's update script that also updated the VS Code extension were deleted. I have a branch where I pull those deleted parts into a new update script for the extension itself. It's working for me locally, so today or tomorrow I will put up a PR (I encountered some issues relating to I think the fact that we're not on Rust 1.59.0 yet, and now I have to re-run the ~1h20m Node packages update).

I think for updating Node packages in general, it involves running the same `generate.sh` script as [adding a new package](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/javascript.section.md#javascript-packages-inside-nixpkgs-javascript-packages-nixpkgs). I might add that to the docs as well, I don't think it's very clear what the intended process is currently. As for this particular VS Code extension, I think adding the update script in the same folder should make it fairly clear how to update it.
