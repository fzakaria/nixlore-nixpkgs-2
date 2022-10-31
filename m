From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: duplicity: Setting B2 credentials in `targetUrl` property without logging them to systemd
Date: Mon, 31 Oct 2022 04:50:35 +0000
Message-ID: <127844.c1296539790@nixpkgs.nixlore.dev>
In-Reply-To: <127844@nixpkgs.nixlore.dev>
References: <127844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127844#issuecomment-1296539790
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

right now i [patch](https://git.uninsane.org/colin/nix-files/src/commit/cb00ae4f9276d9b4acc1aad0c55ad0e6b2a92d75/nixpatches/07-duplicity-rich-url.patch) nixpkgs to have  a `duplicity.escapeUrl` option which if set to false allows $shell_variable access in the url.

i’m thinking better UX would be either a `duplicity.targetUrlExpr = “$MY_URL”` option or `duplicity.targetUrlFile = “/run/secrets/duplicity_url”`. i guess the latter is more robust against quoting errors, etc, but might require a more complicated wrapper.

if we can agree on what a good solution would look like i’m happy to put that together and send out a PR.
