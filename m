From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: 3.39.4 -> 3.40.0
Date: Sat, 19 Nov 2022 12:06:36 +0000
Message-ID: <201550.c1320871391@nixpkgs.nixlore.dev>
In-Reply-To: <201550@nixpkgs.nixlore.dev>
References: <201550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201550#issuecomment-1320871391
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that this update broke 1 `tracker` test seemingly related to some return value from sqlite:

```
$ nix build --no-link -f. -L tracker
...
tracker> 26/37 tracker:core+slow / sparql                              FAIL             1.90s
...
tracker> (/build/tracker-3.4.1/build/tests/core/tracker-sparql-test:2949): Tracker-ERROR **: 12:04:55.395: --- /build/tracker-3.4.1/tests/core/property-paths/alternative-path-3.out    2022-10-26 11:34:53.000000000 +0000
tracker> +++ -  2022-11-19 12:04:55.395358858 +0000
tracker> @@ -1,20 +1,20 @@
tracker> +"Alice"       "55"
tracker> +"Alice"       "56"
tracker> +"Alice"       "7"
tracker> +"Alice"       "78"
tracker>  "Alice"       "Alice"
tracker> -"Alice"       "http://www.w3.org/2000/01/rdf-schema#Resource"
tracker> -"Alice"       "http://xmlns.com/foaf/0.1/Agent"
tracker> -"Alice"       "http://xmlns.com/foaf/0.1/Person"
tracker> -"Alice"       "mailto:alice@work"
tracker> +"Bob" "55"
tracker> +"Bob" "56"
tracker> +"Bob" "7"
tracker> +"Bob" "80"
tracker> +"Bob" "81"
tracker>  "Bob" "Bob"
tracker> -"Bob" "http://www.w3.org/2000/01/rdf-schema#Resource"
tracker> -"Bob" "http://xmlns.com/foaf/0.1/Agent"
tracker> -"Bob" "http://xmlns.com/foaf/0.1/Person"
tracker> -"Bob" "mailto:bob@home"
tracker> -"Bob" "mailto:bob@work"
tracker> +"Eve" "55"
tracker> +"Eve" "56"
tracker> +"Eve" "7"
tracker>  "Eve" "Eve"
tracker> -"Eve" "http://www.w3.org/2000/01/rdf-schema#Resource"
tracker> -"Eve" "http://xmlns.com/foaf/0.1/Agent"
tracker> -"Eve" "http://xmlns.com/foaf/0.1/Person"
tracker> +"Fred"        "55"
tracker> +"Fred"        "56"
tracker> +"Fred"        "7"
tracker> +"Fred"        "84"
tracker>  "Fred"        "Fred"
tracker> -"Fred"        "http://www.w3.org/2000/01/rdf-schema#Resource"
tracker> -"Fred"        "http://xmlns.com/foaf/0.1/Agent"
tracker> -"Fred"        "http://xmlns.com/foaf/0.1/Person"
tracker> -"Fred"        "mailto:fred@edu"
```
