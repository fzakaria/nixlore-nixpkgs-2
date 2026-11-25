From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/openvpn: add network namespace support
Date: Wed, 25 Nov 2026 21:11:33 +0000
Message-ID: <109643.c7174735777@nixpkgs.nixlore.dev>
In-Reply-To: <109643@nixpkgs.nixlore.dev>
References: <109643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109643#issuecomment-7174735777
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Existing `servers.<name>.config` definitions now fail with "option does not exist"; keep the raw input working, or add an explicit migration error and release note.
- Filename-valued `authUserPass` no longer works: `authUserPass = "/run/secrets/openvpn"` fails with "expected a set but found a string", because the implementation assumes a username/password set.
- `settings.dev` defaults to `null` but is typed `types.str`; making it nullable also needs null values left out when rendering, otherwise the generated config contains `dev null`.
