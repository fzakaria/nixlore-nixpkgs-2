From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ability to override kicad-unstable version
Date: Thu, 08 Oct 2020 20:28:45 +0000
Message-ID: <100045.c705805606@nixpkgs.nixlore.dev>
In-Reply-To: <100045@nixpkgs.nixlore.dev>
References: <100045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100045#issuecomment-705805606
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Damn these expressions are complex. Maybe you should write a PR that will make `versions.nix` export a function, that takes a `srcs ? {
i18n = {}; symbols = {}; ...}` as a parameter, and that parameter is then used to generate the final return argument? If the relevant attribute (say `i18n`) is not set, a default is chosen, and if not, the provided is returned. Also, make it a real src - what `fetchFromGitHub` is called.

I've incorporated a somewhat similar approach here: 

- https://github.com/doronbehar/nixpkgs/blob/24f9480eed1b9111639c23ec1fef15656799fea3/pkgs/applications/radio/gnuradio/shared.nix#L8-L14
- https://github.com/doronbehar/nixpkgs/blob/24f9480eed1b9111639c23ec1fef15656799fea3/pkgs/applications/radio/gnuradio/default.nix#L184-L202
