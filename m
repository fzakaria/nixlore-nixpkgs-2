From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockroachdb: 20.1.8 -> {20.1.17, 20.2.14, 21.1.7}
Date: Wed, 01 Sep 2021 07:06:50 +0000
Message-ID: <124378.c909987279@nixpkgs.nixlore.dev>
In-Reply-To: <124378@nixpkgs.nixlore.dev>
References: <124378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124378#issuecomment-909987279
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresql` has major versions 9 to 14 and then sets the "default" version to 13. Old versions (e.g. 9.6, released 5 years ago) get dropped as soon as they have no upstream maintenance anymore.

 `nextcloud` (server) on the other hand does not have a default version, it only has major versions and old (unmaintained) versions first get deprecated, then removed.

It's definitely the right approach to drop versions that are declared EOL/unmaintained upstream. Users need to stop using unmaintained software, and `nixpkgs` can't be burdened with keeping these versions around. If we offer them a range of supported versions such that they can go through the update process at their own pace. My personal opinion is that deprecation notices are an additional _service_ to users, giving them a grace period.

So we could mark 20.1.17 as deprecated on November 12th (https://www.cockroachlabs.com/docs/releases/v20.1.17) and remove it some time later.
