From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: patch failing test due to float comparison
Date: Fri, 15 Oct 2021 20:38:24 +0000
Message-ID: <141796.rc730103655@nixpkgs.nixlore.dev>
In-Reply-To: <141796.rc730088801@nixpkgs.nixlore.dev>
References: <141796@nixpkgs.nixlore.dev> <141796.rc730088801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141796#discussion_r730103655
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/test.patch b/pkgs/development/libraries/tracker/test.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/tests/libtracker-sparql/tracker-resource-test.c
> ++++ b/tests/libtracker-sparql/tracker-resource-test.c
> +@@ -58,7 +58,7 @@ test_resource_get_set_simple (void)
> + 	tracker_resource_set_uri (resource, "http://example.com/5", "http://example.com/");
> + 	tracker_resource_set_datetime (resource, "http://example.com/6", date_time);
> + 
> +-	g_assert_true (tracker_resource_get_first_double (resource, "http://example.com/1") == 0.6);
> ++	g_assert_cmpfloat_with_epsilon (tracker_resource_get_first_double (resource, "http://example.com/1"), 0.6, FLT_EPSILON);

Upstream commented that FLT_EPSILON is fine: 

> Yes, I think it's fine to use 1E-7. The point of that TrackerResource test is mainly to make sure it doesn't crash when you set a value :-)

https://gitlab.gnome.org/GNOME/tracker/-/issues/332#note_1290745
