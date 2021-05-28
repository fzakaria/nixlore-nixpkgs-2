From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/matrix-synapse: migrate to generators.toYAML and other cleanup
Date: Fri, 28 May 2021 15:48:02 +0000
Message-ID: <120260.c850510488@nixpkgs.nixlore.dev>
In-Reply-To: <120260@nixpkgs.nixlore.dev>
References: <120260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120260#issuecomment-850510488
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness sake:
```diff
--- before	2021-05-28 17:43:40.684335487 +0200
+++ after	2021-05-28 17:40:08.175568686 +0200
@@ -1,8 +1,8 @@
 {
-  "account_threepid_delegates": null,
+  "account_threepid_delegates": {},
   "allow_guest_access": false,
   "app_service_config_files": [],
-  "bcrypt_rounds": 12,
+  "bcrypt_rounds": "12",
   "database": {
     "args": {
       "password": "synapse"
@@ -15,11 +15,6 @@
   "enable_registration_captcha": false,
   "event_cache_size": "10K",
   "expire_access_token": false,
-  "federation_rc_concurrent": 3,
-  "federation_rc_reject_limit": 50,
-  "federation_rc_sleep_delay": 500,
-  "federation_rc_sleep_limit": 10,
-  "federation_rc_window_size": 1000,
   "key_refresh_interval": "1d",
   "listeners": [
     {
@@ -62,8 +57,17 @@
     }
   },
   "pid_file": "/run/matrix-synapse.pid",
-  "rc_message_burst_count": 10,
-  "rc_messages_per_second": 0.2,
+  "rc_federation": {
+    "concurrent": "3",
+    "reject_limit": "50",
+    "sleep_delay": "500",
+    "sleep_limit": "10",
+    "window_size": "1000"
+  },
+  "rc_message": {
+    "burst_count": 10,
+    "per_second": "0.2"
+  },
   "recaptcha_private_key": "",
   "recaptcha_public_key": "",
   "recaptcha_siteverify_api": "https://www.google.com/recaptcha/api/siteverify",
@@ -81,7 +85,6 @@
   "turn_uris": [],
   "turn_user_lifetime": "1h",
   "uploads_path": "/var/lib/matrix-synapse/uploads",
-  "url_preview_enabled": false,
-  "user_creation_max_duration": 1209600000,
-  "verbose": 0
+  "user_creation_max_duration": "1209600000",
+  "verbose": "0"
 }
```

The before was converted to json and the keys sorted.
