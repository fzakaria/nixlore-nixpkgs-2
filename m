From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] g4music: init at 2.4
Date: Thu, 17 Aug 2023 01:37:07 +0000
Message-ID: <242943.c1681479519@nixpkgs.nixlore.dev>
In-Reply-To: <242943@nixpkgs.nixlore.dev>
References: <242943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242943#issuecomment-1681479519
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnouvean have you tried playing any mp4 audio files with this (file extension is usually `.m4a`)? g4music was getting stuck on them at the 0:00 timestamp marker -- until i added `gst-plugins-bad` to `buildInputs` and now they play fine.

grepping `audio/mp4` (mime type) in gstreamer codebase hints those indeed don't have support in base or good. not really familiar with the packaging idioms around gstreamer stuff though.
