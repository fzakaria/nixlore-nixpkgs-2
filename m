From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: package all supported versions
Date: Mon, 06 Feb 2023 09:47:39 +0000
Message-ID: <213943.c1418798536@nixpkgs.nixlore.dev>
In-Reply-To: <213943@nixpkgs.nixlore.dev>
References: <213943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213943#issuecomment-1418798536
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #214026 is merged, I think we should structure it like this:

- For older packages, the copy-paste done there is just enough.
- When 1.27 comes out, we could try to "abstract" its derivation with 1.26 into a function, to keep it DRY.
- When 1.23-1.25 fade away, just remove them.
- If somebody still wants to update 1.23-1.25 before they lose upstream support, they can send a separate PR as usual. FWIW I'm planning to do it.

It seems a simple approach to keep the older derivations available, while focusing maintenance efforts in newer ones.
