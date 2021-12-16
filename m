From: "Peter Willemsen" <peter@codebuffet.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch
Date: Thu, 16 Dec 2021 10:05:25 +0000
Message-ID: <150945.patch.6f4663ef70a7@nixpkgs.nixlore.dev>
In-Reply-To: <150945@nixpkgs.nixlore.dev>
References: <150945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150945/commits/6f4663ef70a7e1290f43b940f8236f8cf0622bea
X-GitHub-Login: peterwilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Alexander Bantyev <balsoft@balsoft.ru>
---
 .../linux/linux-laptop-system-tray-extensions/state.patch       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch b/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch
index c19d463ef164..d881b38a54a1 100644
--- a/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch
+++ b/pkgs/os-specific/linux/linux-laptop-system-tray-extensions/state.patch
@@ -5,7 +5,7 @@
  
          # init state manager
 -        self.state_manager = StateManager(filename=self.project_path + "/state.json")
-+        self.state_manager = StateManager(filename=os.path.expanduser("~") + "/.local/ste/state.json")
++        self.state_manager = StateManager(filename=os.getenv("XDG_STATE_HOME", os.path.expanduser("~") + "/.local/state") + "/ste/state.json")
  
          # init event manager and extras
          self.core_event_queue = queue.Queue()
