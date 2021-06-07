From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Firefox_shows_public_certificate_authorities_as_=E2=80=9Cno?= =?utf-8?q?t_recognized_by_Mozilla=E2=80=9D?=
Date: Mon, 07 Jun 2021 13:02:27 +0000
Message-ID: <126065.c855905747@nixpkgs.nixlore.dev>
In-Reply-To: <126065@nixpkgs.nixlore.dev>
References: <126065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126065#issuecomment-855905747
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so nss uses p11kit since #96763 to make every nss consumer rely on the system certificate store. We could rebuild firefox with the nss override you mentioned, that would then decouple firefox from the central certificate store, but the kicker is, that our cacert package is extracted from nss itself, so it is in fact the same IIUC. So it might make sense to look into how they certify those, that makes Firefox see them as recognized.
