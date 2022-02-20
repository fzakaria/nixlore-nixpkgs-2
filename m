From: "jyooru" <jyooru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust: error: the lock file Cargo.lock needs to be updated but ...
Date: Sun, 20 Feb 2022 00:47:11 +0000
Message-ID: <160975.c1046133593@nixpkgs.nixlore.dev>
In-Reply-To: <160975@nixpkgs.nixlore.dev>
References: <160975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160975#issuecomment-1046133593
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens when Cargo.lock is out of date in the repository.

You will need to apply this patch to update Cargo.lock:

```diff
diff --git a/Cargo.lock b/Cargo.lock
index 963e40e..fb76d78 100644
--- a/Cargo.lock
+++ b/Cargo.lock
@@ -230,7 +230,7 @@ dependencies = [

 [[package]]
 name = "fishnet"
-version = "2.5.1-dev"
+version = "2.5.1"
 dependencies = [
  "arrayvec",
  "atty",
```
