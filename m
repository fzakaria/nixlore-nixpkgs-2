From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inkscape: allow loading external extensions
Date: Wed, 09 Sep 2020 19:16:33 +0000
Message-ID: <95114.c689763023@nixpkgs.nixlore.dev>
In-Reply-To: <95114@nixpkgs.nixlore.dev>
References: <95114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95114#issuecomment-689763023
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you add it to the inkscapeExtensions attribute? I followed the convention by vscode to have this list empty by default, you only get the extensions that you add yourself.

Ok - so I guess the intended way to use this would be `inkscape-with-extensions.override { inkscapeExtensions = [ inkscape-extensions.hexmap ]; }`?

Do you think there might be value in having something like an `inkscapeFull` with _all_ known extensions to make this available in a more... ergonomic way? i.e. possible to address through a single attribute, not having to break into expression-writing.

(I also came across how `terraform` handles extensions today, which allows you to do `terraform_0_12.withPlugins (p: p.fooplugin)`, which is pretty neat)
