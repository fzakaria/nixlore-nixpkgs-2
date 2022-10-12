From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 12 Oct 2022 23:07:07 +0000
Message-ID: <192285.c1276821171@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1276821171
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a quick review by @Kloenk I made the following changes:

- Package
  - Static frontend files are digested and compressed (cf. <https://hexdocs.pm/phoenix/Mix.Tasks.Phx.Digest.html>)
- Module
  - The `RELEASE_COOKIE` variable is set to the cookie itself instead of its path.
  - The HTTP listener can be bound to a Unix socket.

@Kloenk, do you think that adjusting the socket permissions in `ExecStartPost` (see `socketScript`) is reasonable or would you rather patch Akkoma to set them?
