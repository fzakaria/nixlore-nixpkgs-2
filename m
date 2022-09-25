From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 25 Sep 2022 16:42:50 +0000
Message-ID: <192285.c1257231601@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1257231601
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I corrected an error in the module documentation concerning the encoding of some of the secrets. They aren’t actually base64‐encoded, even though the mix tasks use base64 to generate them. Since they are used as inputs for hash functions, I assume that any byte string with sufficient entropy is suitable, although strings which are not valid UTF-8 or contain null bytes may pose problems when treated as character strings.

Limiting secrets to unreserved characters according to [RFC 3986](https://www.rfc-editor.org/rfc/rfc3986#page-13), like in the examples in the module documentation, provides a more than sufficient amount of entropy (~386.84 bits for the secrets and ~48.36 bits for the salts) and will probably never break any tooling involved in handling them.

Assuming that making the frontends available under `akkoma-frontends` is acceptable, I feel like this PR is ready now.
