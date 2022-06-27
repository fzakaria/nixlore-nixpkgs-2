From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.cachelib: 0.8.0 -> 0.9.0
Date: Mon, 27 Jun 2022 06:56:28 +0000
Message-ID: <179280.c1166953166@nixpkgs.nixlore.dev>
In-Reply-To: <179280@nixpkgs.nixlore.dev>
References: <179280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179280#issuecomment-1166953166
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179280` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- apache-airflow
- python310Packages.apache-airflow
- python310Packages.graphite_api
- python310Packages.howdoi
- python310Packages.influxgraph
- python39Packages.apache-airflow
- python39Packages.graphite_api
- python39Packages.howdoi
- python39Packages.influxgraph

  2 packages failed to build:

- python39Packages.flask-caching
- python39Packages.flask-common

  8 packages built:

- isso
- octoprint
- python310Packages.cachelib
- python310Packages.flask-caching
- python310Packages.flask-common
- python310Packages.flask-session
- python39Packages.cachelib
- python39Packages.flask-session

The failures seem to be actually related to the cache:
```
    def test_cached_view(app, cache):
        @app.route("/")
        @cache.cached(2)
        def cached_view():
            return str(time.time())

        tc = app.test_client()

        rv = tc.get("/")
        the_time = rv.data.decode("utf-8")

        time.sleep(1)

        rv = tc.get("/")

>       assert the_time == rv.data.decode("utf-8")
E       AssertionError: assert '1656312705.942673' == '1656312707.015083'
E         - 1656312707.015083
E         + 1656312705.942673
```
