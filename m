From: "danc86" <danc86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cryptsetup 2.4.3 -> 2.5.0 update breaks builds of fido2luks
Date: Sun, 28 Aug 2022 05:44:34 +0000
Message-ID: <188524.c1229381877@nixpkgs.nixlore.dev>
In-Reply-To: <188524@nixpkgs.nixlore.dev>
References: <188524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188524#issuecomment-1229381877
X-GitHub-Login: danc86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it rightly, some changes in cryptsetup headers in 2.5 resulted in API changes in the bindgen-generated bindings in libcryptsetup-rs-sys (these constants disappeared).

Seems there is a corresponding "fix" / workaround in libcryptsetup-rs-sys here: https://github.com/stratis-storage/libcryptsetup-rs/pull/224

fido2luks builds successfully against libcryptsetup-rs 0.5.1 (which pulls in that workaround). It fails to build against 0.6.0 because of some other API changes (perhaps also unintentional).
