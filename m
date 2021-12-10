From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Audacity_3.0.2_:_can=E2=80=99t_close_after_saving_project_o?= =?utf-8?q?n_NixOS_21.05?=
Date: Fri, 10 Dec 2021 17:21:57 +0000
Message-ID: <130347.c991153693@nixpkgs.nixlore.dev>
In-Reply-To: <130347@nixpkgs.nixlore.dev>
References: <130347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130347#issuecomment-991153693
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The requirement has also been removed by Audacity (https://github.com/audacity/audacity/pull/1802), which now uses a different method to estimate disk usage. Applying that patch could be an option, I’ll look into that later.

I tried tenacity, which fixed the problem, but it didn’t work as reliably as Audacity, so I personally will continue to use the overriden Audacity for now.

The reason why I reopened this issue is because I wanted to avoid frustration with people trying to run the audacity package and experiencing this problem. I think the package should be either functional out of the box without requiring to manually override sqlite or be marked as broken.
