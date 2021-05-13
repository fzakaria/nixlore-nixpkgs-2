From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.9.10_=E2=86=92_2.9.12?=
Date: Thu, 13 May 2021 17:27:03 +0000
Message-ID: <122851.c840711103@nixpkgs.nixlore.dev>
In-Reply-To: <122851@nixpkgs.nixlore.dev>
References: <122851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122851#issuecomment-840711103
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, it is precisely because of the [extra `print` in libxslt](https://github.com/GNOME/libxslt/blob/v1.1.34/configure.ac#L549) – `$dev/bin/xml2-config --libs print` [now correctly exits with status `1`](https://gitlab.gnome.org/GNOME/libxml2/-/commit/2a357ab99e6f5c9196384b11cd91dd993f93014c), while previously, it just failed silently.

It has been fixed in [libxslt master](https://gitlab.gnome.org/GNOME/libxslt/-/commit/90c34c8bb90e095a8a8fe8b2ce368bd9ff1837cc). But using `pkg-config` is better solution anyway.
