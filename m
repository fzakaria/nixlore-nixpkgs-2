From: "Dylan M. Taylor" <dylan@dylanmtaylor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chef-cli, inspec, serverspec: Fix Gemfile deprecation warnings
Date: Fri, 05 May 2023 03:12:22 +0000
Message-ID: <230026.patch.30f26d070db7@nixpkgs.nixlore.dev>
In-Reply-To: <230026@nixpkgs.nixlore.dev>
References: <230026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230026/commits/30f26d070db7778ee085c1a3eea7153e7c84767e
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This resolves the following warning in these packages:

[DEPRECATED] This Gemfile does not include an explicit global source. Not using an explicit global source may result in a different lockfile being generated depending on the gems you have installed locally before bundler is run. Instead, define a global source in your Gemfile like this: source "https://rubygems.org".
---
 pkgs/tools/misc/chef-cli/Gemfile   | 5 ++---
 pkgs/tools/misc/inspec/Gemfile     | 7 +++----
 pkgs/tools/misc/serverspec/Gemfile | 5 ++---
 3 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/tools/misc/chef-cli/Gemfile b/pkgs/tools/misc/chef-cli/Gemfile
index b02c6a2a9241..2b0f5743e5a0 100644
--- a/pkgs/tools/misc/chef-cli/Gemfile
+++ b/pkgs/tools/misc/chef-cli/Gemfile
@@ -1,3 +1,2 @@
-source 'https://rubygems.org' do
-  gem "chef-cli"
-end
+source 'https://rubygems.org'
+gem "chef-cli"
diff --git a/pkgs/tools/misc/inspec/Gemfile b/pkgs/tools/misc/inspec/Gemfile
index 35994813924f..b1627ca5e5d4 100644
--- a/pkgs/tools/misc/inspec/Gemfile
+++ b/pkgs/tools/misc/inspec/Gemfile
@@ -1,4 +1,3 @@
-source 'https://rubygems.org' do
-  gem "inspec"
-  gem "inspec-bin"
-end
+source 'https://rubygems.org'
+gem "inspec"
+gem "inspec-bin"
diff --git a/pkgs/tools/misc/serverspec/Gemfile b/pkgs/tools/misc/serverspec/Gemfile
index 7fa6999daf8a..97bc14a34e9f 100644
--- a/pkgs/tools/misc/serverspec/Gemfile
+++ b/pkgs/tools/misc/serverspec/Gemfile
@@ -1,3 +1,2 @@
-source 'https://rubygems.org' do
-  gem 'serverspec'
-end
+source 'https://rubygems.org'
+gem 'serverspec'
