From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meld displays nothing in right pane when comparing directories
Date: Tue, 19 Dec 2023 14:55:43 +0000
Message-ID: <106844.c1862920277@nixpkgs.nixlore.dev>
In-Reply-To: <106844@nixpkgs.nixlore.dev>
References: <106844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106844#issuecomment-1862920277
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildInputs` only declares dependencies. It is the responsibility of the builder to ensure the application can access them. We no longer do this for icons since they are big and user specific.

But in this case, it is sufficient to add an empty `hicolor-icon-theme` to `XDG_DATA_DIRS` so maybe we should make `wrapGAppsHook` do it automatically.
