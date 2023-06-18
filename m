From: "stasjok" <stasjok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-langservers-extracted: repackage with buildNpmPackage
Date: Sun, 18 Jun 2023 19:40:25 +0000
Message-ID: <234888.c1596246923@nixpkgs.nixlore.dev>
In-Reply-To: <234888@nixpkgs.nixlore.dev>
References: <234888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234888#issuecomment-1596246923
X-GitHub-Login: stasjok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unless vscodium exposes the servers (it might, but that's a deviation from what this package is upstream), vscode is necessary.

I overrided this package with `prev.vscode-langservers-extracted.override {vscode = final.vscodium;}` and looks like it is the same. json-language-server works fine. I'm not sure about others. When I run them, I get a really big dump of javascript code to console. I get the same behavior with either vscode or vscodium. Only json-language-server doesn't print it (except an error that I shouldn't just run it `Error: Connection input stream is not set. Use arguments of createConnection or set command line parameters: '--node-ip c', '--stdio' or '--socket={number}'`).
