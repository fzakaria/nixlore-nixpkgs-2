From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Provide NixOS module option to enable the paperless exporter.
Date: Wed, 12 Jul 2023 16:33:11 +0000
Message-ID: <242084.c1632860505@nixpkgs.nixlore.dev>
In-Reply-To: <242084@nixpkgs.nixlore.dev>
References: <242084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1632860505
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ctheune, maybe you'd like to reuse my [service snippet](https://github.com/NixOS/nixpkgs/pull/242084#issuecomment-1627703806):
- It removes the need for a separate timer
- It removes option `postScript`.
  Users can simply define: `systemd.services.paperless-export.postStart/preStart`.
  An alternative would be to use `script` instead of `ExecStart`. 
  Then users could do `systemd.services.paperless-export.script = mkBefore/mkAfter "..."`.
