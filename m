From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner module re-registers too often.
Date: Sat, 05 Feb 2022 22:18:53 +0000
Message-ID: <158284.c1030708130@nixpkgs.nixlore.dev>
In-Reply-To: <158284@nixpkgs.nixlore.dev>
References: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284#issuecomment-1030708130
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [Runners API | GitLab](https://docs.gitlab.com/ee/api/runners.html#reset-runners-authentication-token) it looks simple enough that we could easily script it using curl or wget. We could even periodically refresh tokens to mitigate the impact of leaks (although the API isn't safe because if we call it but fail to process the response we may revoke the old token without knowing the new token). This means that we could register or update our config, including only enforcing particular values.
