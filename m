From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: build with buildMozillaMach
Date: Wed, 31 May 2023 14:49:51 +0000
Message-ID: <233305.c1570385378@nixpkgs.nixlore.dev>
In-Reply-To: <233305@nixpkgs.nixlore.dev>
References: <233305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233305#issuecomment-1570385378
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your effort on this! I really appreciate it. I didn't even know about `buildMozillaMach` before. Especially that Mullvad Browser can be built with it fairly easily as well. I might continue this work, but I'm not sure when I'll get around to it.

---

The new `mullvad-browser` using `buildMozillaMach` (right) indeed has a different fingerprint than the current `mullvad-browser` (left):

![Screenshot from 2023-05-31 16-29-58](https://github.com/NixOS/nixpkgs/assets/3314323/c49c85e4-933d-42a2-b3e4-13f000bd6b6f)
![Screenshot from 2023-05-31 16-30-27](https://github.com/NixOS/nixpkgs/assets/3314323/3156aa25-42a8-4c5c-97ce-3cf93b02aee5)

The most important differences I found are in the following creep.js sections:
- Timezone
- Fonts
- DOMRect / SVGRect
- Media
- Window
  - The keys are the same, but they are in a different order (MutationObserver is in a different position).
    Apparently this is enough for the fingerprint to differ.
