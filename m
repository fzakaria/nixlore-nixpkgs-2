From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: expose conf / streamScript in passthru
Date: Sat, 13 Mar 2021 12:47:34 +0000
Message-ID: <116119.c798316773@nixpkgs.nixlore.dev>
In-Reply-To: <116119@nixpkgs.nixlore.dev>
References: <116119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116119#issuecomment-798316773
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should expose those implementation details. The format of this "conf" file is likely to change, for example when new layering solutions become available (#48462) or when other changes are made, for example to support all `buildImage` features.
Perhaps you could add support for your use case directly? That way we can also have a test, ensuring that future changes to dockerTools don't break the tagging solution.
