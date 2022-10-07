From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Fri, 07 Oct 2022 23:22:58 +0000
Message-ID: <192285.c1272156064@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1272156064
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the following changes to the module:

- Connection to PostgreSQL uses a Unix socket by default, enabling (password‐less) peer authentication.
- The database is initialised on startup – this should work both for local databases (out of the box) and dedicated database servers (with explicit configuration). 
- Some secrets are initialised automatically if the referenced files do not exist, enabling use of the module without explicitly configuring any secrets.
- An nginx virtual host is configured.
