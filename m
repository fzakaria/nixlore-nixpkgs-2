From: "weiren2" <weiren2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: fix broken links to public assets
Date: Sun, 19 Feb 2023 08:56:22 +0000
Message-ID: <217025.c1435929198@nixpkgs.nixlore.dev>
In-Reply-To: <217025@nixpkgs.nixlore.dev>
References: <217025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217025#issuecomment-1435929198
X-GitHub-Login: weiren2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent some more time on this issue. Commit 06a70ad moves the public assets (`public`) to `build` directory (`$out/share/outline/build`) during the install phase. This should fix the issue with [path to the email image](https://github.com/outline/outline/blob/21ce145f67b26cd7c4493258c65b5d1731b23a79/server/emails/mailer.tsx#L87), which assumes that `public` directory is accessible in the current working directory (CWD is `$out/share/outline/build` on NixOS). However, moving the location of  `public` breaks the existing [routing/path of static images](https://github.com/outline/outline/blob/21ce145f67b26cd7c4493258c65b5d1731b23a79/server/routes/index.ts#L32), which uses `__dirname` and some relative path (i.e., it assumes `public` is accessible under `$out/share/outline`).

### TLDR:
In the end, I just reverted the changes of 06a70ad and create a symlink of `public` under the `build` directory. The links to static images are working again.

### Questions:
 - Hopefully this can also address the original issue in 06a70ad. @xanderio Could you help test if this PR actually fixes the problem?
 - Since I'm still a newbie in the Nix world, I'm not sure if using symlinks when packaging is a good practice or not. Please let me know if there are better ways.
