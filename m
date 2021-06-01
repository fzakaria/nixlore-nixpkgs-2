From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode (installed from nixpkgs.vscode or nixpkgs.vscode-with-extensions) cannot access the extensions store
Date: Tue, 01 Jun 2021 20:06:25 +0000
Message-ID: <125222.c852411746@nixpkgs.nixlore.dev>
In-Reply-To: <125222@nixpkgs.nixlore.dev>
References: <125222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125222#issuecomment-852411746
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [9815:0601/155202.015482:ERROR:ssl_client_socket_impl.cc(924)] handshake failed; returned -1, SSL error code 1, net_error -202
> [main 2021-06-01T12:52:02.016Z] Error: net::ERR_CERT_AUTHORITY_INVALID

Looks like the package does not have access to the certificates database.
I don't use a non-nixos system, but I think you could just add `cacert` to your list of packages to resolve the issue.
