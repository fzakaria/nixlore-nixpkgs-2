From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.scikit-optimize: 0.6 -> 0.8.1
Date: Mon, 14 Sep 2020 21:58:38 +0000
Message-ID: <97990.r488185109@nixpkgs.nixlore.dev>
In-Reply-To: <97990@nixpkgs.nixlore.dev>
References: <97990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97990#pullrequestreview-488185109
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This doesn't fully fix the build of ``scikit-optimize``, because it still tries to build ``python27Packages.scikit-optimize``. If ``python27Packages.joblib`` is disabled like ``disabled = pythonOlder "3.6";``, then that will fully fix the build.

https://github.com/joblib/joblib/blob/19db4f58ac502a4bd01ab07aa31b2fc8756bcc3a/setup.py#L56
