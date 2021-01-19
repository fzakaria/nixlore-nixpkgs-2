From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.url-normalize: init at 1.4.3
Date: Tue, 19 Jan 2021 19:36:49 +0000
Message-ID: <109994.c763080441@nixpkgs.nixlore.dev>
In-Reply-To: <109994@nixpkgs.nixlore.dev>
References: <109994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109994#issuecomment-763080441
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabaff Why update component-packages.nix if both components using url-normalize are still missing something else?

Because `component-packages.nix` is updated every time `parse-requirements.py` is run. If we don't update `component-packages.nix` when a new dependency is available then we end up with conflicts. I tried to de-couple the update of `component-packages.nix` from the dependency addition (mainly to reduce the amount of commits) but the next person had to update the file, `parse-requirements.py` picked-up both dependencies and this is not an ideal situation if stuff has to be reverted.
