From: "storvik" <storvik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Tue, 22 Sep 2020 11:04:02 +0000
Message-ID: <98405.c696651521@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-696651521
X-GitHub-Login: storvik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, this would be a good solution when it comes to getting lsp-dart to use the same dart version as flutter. 

Somehow related issue is when using the `flutter-dev` and `flutter-beta` package in nix. The `lsp-dart-flutter-command` in lsp-dart looks for an executable called flutter, and does not allow the user to configure this. This means that even if I specify `lsp-dart-flutter-sdk-dir` it won't find flutter, and an error message is displayed when opening a flutter project. 

> [LSP Dart] Flutter command not found in path

This is however more related to lsp-dart, then nix, so maybe I should open an issue there instead? I think the simplest solution would be to add an option to customize flutter binary name in lsp-dart. This way one could easily jump between using flutter, flutter-beta and flutter-dev in different projects, for example using `.dir-locals.el`.
