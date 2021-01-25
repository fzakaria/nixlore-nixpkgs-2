From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google set to limit Chromium usage of Google APIs
Date: Mon, 25 Jan 2021 20:34:39 +0000
Message-ID: <110245.c767096213@nixpkgs.nixlore.dev>
In-Reply-To: <110245@nixpkgs.nixlore.dev>
References: <110245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110245#issuecomment-767096213
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quoting a couple lines here from the email thread, since it was initially unclear to me exactly which keys we needed to remove:

> The change we announced impacts the ability to "Sign into Chrome" and consequently first party features that depend on being signed into Chrome. This does not include Safe Browsing, which doesn't depend on being signed into Chrome, and is available to third parties for non-commercial use (cf https://developers.google.com/safe-browsing).

and

> This is a (partial) list of APIs Chrome depends on, including APIs available to third parties. The changes we announced affect the OAuth 2.0 client id and secret which are used for signing into Chrome, not the API key.

So, we'll just need to remove `google_default_client_id` and `google_default_client_secret`, but not `google_api_key` from our builds.
