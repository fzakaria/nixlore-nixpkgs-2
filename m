From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: Add official tailwindcss plugins
Date: Thu, 06 Jan 2022 14:55:44 +0000
Message-ID: <153677.c1006654546@nixpkgs.nixlore.dev>
In-Reply-To: <153677@nixpkgs.nixlore.dev>
References: <153677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153677#issuecomment-1006654546
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested this on macOS, using the following packages:

```nix
                  pkgs.nodePackages.tailwindcss
                  pkgs.nodePackages.postcss
                  pkgs.nodePackages."@tailwindcss/typography"
                  pkgs.nodePackages."@tailwindcss/aspect-ratio"
                  pkgs.nodePackages."@tailwindcss/forms"
                  pkgs.nodePackages."@tailwindcss/line-clamp"
```

The CLI runs with all the 4 plugins enabled in `tailwind.config.js`:

```js
  plugins: [
    require('@tailwindcss/typography'),
    require('@tailwindcss/forms'),
    require('@tailwindcss/line-clamp'),
    require('@tailwindcss/aspect-ratio')
  ]
```

Without this PR, it would normally fail trying to find any of these plugins.

Finally, with this change, I can get tailwindcss running (in https://github.com/srid/ema/issues/20#issuecomment-1004212958 etc) without writing a `package.json` or depending on npm.
