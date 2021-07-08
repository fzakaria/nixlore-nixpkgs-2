From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Add `ninja` as a `propagatedBuildInputs`
Date: Thu, 08 Jul 2021 19:20:24 +0000
Message-ID: <129679.c876684500@nixpkgs.nixlore.dev>
In-Reply-To: <129679@nixpkgs.nixlore.dev>
References: <129679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129679#issuecomment-876684500
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not very fond of this.

- It should be Linux-only since Darwin supports XCode backend. But I think different behaviour across platforms would be confusing.
- Propagation is annoying to deal with (e.g. when overriding) so I would like to limit it where necessary.
- Meson and ninja is completely different software and you are invoking them separately (either explicitly or through setup hook) so it makes more sense to me to add them as dependencies separately too.

---

Also it would need to be in native inputs.
