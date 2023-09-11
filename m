From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeline: 2.6.0 -> 2.9.0
Date: Mon, 11 Sep 2023 15:53:33 +0000
Message-ID: <254575.c1714161709@nixpkgs.nixlore.dev>
In-Reply-To: <254575@nixpkgs.nixlore.dev>
References: <254575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254575#issuecomment-1714161709
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program crashes when i start it. The developer can't reproduce it: https://sourceforge.net/p/thetimelineproj/backlog/176/
```
[nix-shell:~/code/nixpkgs]$ timeline 
Traceback (most recent call last):
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/bin/.timeline-wrapped", line 67, in <module>
    main()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/bin/.timeline-wrapped", line 63, in main
    start_wx_application()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/setup.py", line 71, in start_wx_application
    main_frame = MainFrame()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/frames/mainframe/mainframe.py", line 84, in __init__
    self._create_gui()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/frames/mainframe/mainframe.py", line 223, in _create_gui
    self._create_main_panel()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/frames/mainframe/mainframe.py", line 234, in _create_main_panel
    self._main_panel = MainPanel(self)
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/mainpanel.py", line 46, in __init__
    self._create_gui()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/mainpanel.py", line 79, in _create_gui
    self._timeline_panel = TimelinePanel(self, self._main_frame)
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/timelinepanel.py", line 63, in __init__
    TimelinePanelGuiCreator.__init__(self, parent)
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/timelinepanelguicreator.py", line 57, in __init__
    self._create_gui()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/timelinepanelguicreator.py", line 69, in _create_gui
    self._create_splitter()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/timelinepanelguicreator.py", line 102, in _create_splitter
    self._create_sidebar()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/timelinepanelguicreator.py", line 111, in _create_sidebar
    self.sidebar = Sidebar(self._main_frame, self.splitter)
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/sidebar.py", line 33, in __init__
    self._create_gui()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/sidebar.py", line 54, in _create_gui
    self.category_tree = CustomCategoryTree(self, self._main_frame.config)
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/categorytree.py", line 39, in __init__
    self._create_context_menu()
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/categorytree.py", line 210, in _create_context_menu
    add_item(
  File "/nix/store/6f4i9h2rvkymy5cqjw03wm08xbpkvmj4-timeline-2.9.0/lib/python3.9/site-packages/timelinelib/wxgui/components/categorytree.py", line 203, in add_item
    item = wx.MenuItem(self.context_menu, wx.ID_ANY, name)
TypeError: MenuItem(): argument 2 has unexpected type 'StandardID'
```
Can our packaging somehow cause this?
