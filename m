From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvmXX-ce: add sourcesPath parameter
Date: Thu, 16 Jun 2022 08:51:22 +0000
Message-ID: <168908.c1157404171@nixpkgs.nixlore.dev>
In-Reply-To: <168908@nixpkgs.nixlore.dev>
References: <168908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168908#issuecomment-1157404171
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thiagokokada As a followup, putting the same in environment.systemPackages on darwin fails as well. Is there a way I'm missing to bypass the installCheckPhase on darwin via a passed argument, or would that require actually modifying mkGraal itself? (I'm perhaps optimistically assuming it's building fine and just breaking on the check. If there's not a way, I can try adding that as a potential variable to see if that resolves the issue.)

You could probably do `graalvm17-ce-wasm.overrideAttrs (oldAttrs: { doInstallCheck = false; }` I think to skip the checks.
