From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ddclient: replace password with passwordFile option
Date: Sat, 06 Nov 2021 14:35:56 +0000
Message-ID: <143705.c962460686@nixpkgs.nixlore.dev>
In-Reply-To: <143705@nixpkgs.nixlore.dev>
References: <143705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143705#issuecomment-962460686
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr @aanderse Given that ddclient is `DynamicUser=true` and doesn't use a privileged `ExecStartPre` to generate the config, what are the intended permissions for `passwordFile` that would allow the service to read it without the password being world-readable?

EDIT: also `configFile` may contain passwords, and should be similarly handled.
