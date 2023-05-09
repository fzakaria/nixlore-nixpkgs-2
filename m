From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.apache-airflow: 2.5.0 -> 2.5.1
Date: Tue, 09 May 2023 21:35:35 +0000
Message-ID: <214565.c1540922802@nixpkgs.nixlore.dev>
In-Reply-To: <214565@nixpkgs.nixlore.dev>
References: <214565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214565#issuecomment-1540922802
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @risicle has already done some work on this. It's blocked by the fact that flask-appbuilder doesn't work with flask-sqlalchemy >= 3, which has already been upgraded in nixpkgs. There is a draft PR but it hasn't been progressed since last year. I've filed https://github.com/dpgaspar/Flask-AppBuilder/issues/2038 to try to move it along.

One option would be to add separate versions of these dependencies within apache-airflow, similar to what we do for home-assistant. Since airflow is often used as a standalone server process this might be to too terrible.
