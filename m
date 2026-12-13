From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/gitlab: create Alice's and Bob's tokens in one rails runner
Date: Sun, 13 Dec 2026 00:33:17 +0000
Message-ID: <601615.patch.c60a42ea7140@nixpkgs.nixlore.dev>
In-Reply-To: <601615@nixpkgs.nixlore.dev>
References: <601615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601615/commits/c60a42ea7140b612a7d542de047a57e664942e71
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode (Muse Ember 1.1 Free)
---
 nixos/tests/gitlab/gitlab.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 9461d8b953a6..b26091d37738 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -242,16 +242,19 @@ in
               gitlab.succeed(
                   """[ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H 'Authorization: Bearer ${rootPAT}' -d @${createUserAlice} http://gitlab/api/v4/users)" = "201" ]"""
               )
-              gitlab.succeed(
-                  "/run/wrappers/bin/sudo -u gitlab gitlab-rails runner \"token = User.find_by_username('alice').personal_access_tokens.create(scopes: ['api'], name: 'Test Token', expires_at: 365.days.from_now); token.set_token('${alicePAT}'); token.save!\""
-              )
 
           with subtest("Create user Bob"):
               gitlab.succeed(
                   """ [ "$(curl -o /dev/null -w '%{http_code}' -X POST -H 'Content-Type: application/json' -H 'Authorization: Bearer ${rootPAT}' -d @${createUserBob} http://gitlab/api/v4/users)" = "201" ]"""
               )
+
+          # Create Alice's and Bob's personal access tokens in a single
+          # `gitlab-rails runner` invocation. Booting Rails dominates the
+          # cost of token creation, so running it twice would repeat that
+          # startup.
+          with subtest("Create personal access tokens for Alice and Bob"):
               gitlab.succeed(
-                "/run/wrappers/bin/sudo -u gitlab gitlab-rails runner \"token = User.find_by_username('bob').personal_access_tokens.create(scopes: ['api'], name: 'Test Token', expires_at: 365.days.from_now); token.set_token('${bobPAT}'); token.save!\""
+                  "/run/wrappers/bin/sudo -u gitlab gitlab-rails runner \"token = User.find_by_username('alice').personal_access_tokens.create(scopes: ['api'], name: 'Test Token', expires_at: 365.days.from_now); token.set_token('${alicePAT}'); token.save!; token = User.find_by_username('bob').personal_access_tokens.create(scopes: ['api'], name: 'Test Token', expires_at: 365.days.from_now); token.set_token('${bobPAT}'); token.save!\""
               )
 
           with subtest("Setup Git and SSH for Alice"):
