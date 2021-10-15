From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus: 2.27.1 -> 2.30.3
Date: Fri, 15 Oct 2021 19:37:55 +0000
Message-ID: <141477.c944613514@nixpkgs.nixlore.dev>
In-Reply-To: <141477@nixpkgs.nixlore.dev>
References: <141477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141477#issuecomment-944613514
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copying my text from Matrix to @K900 to here, as it seems quite relevant. :) 


if you can validate that it runs and works in a setup that you have used with it, it would be great. I have currently set it up, and it's running fine on my instance. However, there is a dirty hack in the current PR, but I don't really see any other way.

They have implemented a "module" system, that seems very hacky. But seeing as I am building the only module they currently have (codemirror-promql), then I don't think it makes sense, to actually run their build system.

You can see the hack here - https://github.com/NixOS/nixpkgs/pull/141477/files#diff-ca9e5cc95e3ef1d454502e3df0bd0c621434832f1f9feef52dac9a970a5c2100R83

Also, I think that some of the things in the patchPhase, should actually just be in the configure phase. Ie. all the symbolic links, should maybe just be in configure phase. And the one where I override the build modules script, should be in the patch phase.

TL;DR I am currently running this in my own setup, but would love anyone that could try it in their own current setup to validate it. I need some feedback on the hack I have made (check link above), and feedback on how to split up the `patchPhase`. I have already given a suggestion.
