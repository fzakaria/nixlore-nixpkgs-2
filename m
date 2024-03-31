From: "nixypanda" <nixypanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: fix on Darwin
Date: Sun, 31 Mar 2024 08:12:11 +0000
Message-ID: <211321.c2028596120@nixpkgs.nixlore.dev>
In-Reply-To: <211321@nixpkgs.nixlore.dev>
References: <211321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211321#issuecomment-2028596120
X-GitHub-Login: nixypanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode I tried this https://github.com/nixypanda/nixpkgs/commit/87c5aa979c8a82fc462fabfdd225bb8c2df02696. I used this in my own dotfiles -> https://github.com/nixypanda/dotfiles/pull/13.

This does build, however when I try to use it, it does not work.

# Details
I tried to debug a rust program with it. I do this by starting a test in debug mode
OS: 14.2.1 (23C71)
Arch: x86_64 (Intel mac)
Editor: neovim (I did not try it with VSCode)

## codelldb application logs

logs
```
[debug-adapter stderr] [DEBUG codelldb] New debug session

[debug-adapter stderr] [DEBUG codelldb::dap_codec] --> {"command":"initialize","arguments":{"clientName":"neovim","adapterID":"nvim-dap","pathFormat":"path","columnsStartAt1":true,"linesStartAt1":true,"supportsRunInTerminalRequest":true,"supportsVariableType":true,"supportsProgressReporting":true,"supportsStartDebuggingRequest":true,"locale":"en_US.UTF-8","clientID":"neovim"},"type":"request","seq":1}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":1,"type":"response","request_seq":1,"success":true,"command":"initialize","body":{"exceptionBreakpointFilters":[{"default":true,"filter":"cpp_throw","label":"C++: on throw","supportsCondition":true},{"default":false,"filter":"cpp_catch","label":"C++: on catch","supportsCondition":true}],"supportTerminateDebuggee":true,"supportsCancelRequest":true,"supportsCompletionsRequest":true,"supportsConditionalBreakpoints":true,"supportsConfigurationDoneRequest":true,"supportsDataBreakpoints":true,"supportsDelayedStackTraceLoading":true,"supportsDisassembleRequest":true,"supportsEvaluateForHovers":true,"supportsExceptionFilterOptions":true,"supportsExceptionInfoRequest":true,"supportsFunctionBreakpoints":true,"supportsGotoTargetsRequest":true,"supportsHitConditionalBreakpoints":true,"supportsInstructionBreakpoints":true,"supportsLogPoints":true,"supportsReadMemoryRequest":true,"supportsSetVariable":true,"supportsSteppingGranularity":true,"supportsWriteMemoryRequest":true}}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] --> {"command":"launch","arguments":{"name":"Rust debug client","env":{"DKLD_LIBRARY_PATH":"\/nix\/store\/ji1wi85zhawx0nr9sr32srbmh1l1wnjb-rust-default-1.77.0\/lib\/rustlib\/x86_64-apple-darwin\/lib:\/Users\/sherubthakur\/Documents\/open-source\/delta\/target\/debug\/deps"},"args":["handlers::difftastic_json::tests::test_json_conversion_change","--exact","--nocapture"],"stopOnEntry":false,"program":"\/Users\/sherubthakur\/Documents\/open-source\/delta\/target\/debug\/deps\/delta-7589a50a6e9d8b41","request":"launch","type":"codelldb","cwd":"\/Users\/sherubthakur\/Documents\/open-source\/delta"},"type":"request","seq":2}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":2,"type":"event","event":"output","body":{"category":"console","output":"Console is in 'commands' mode, prefix expressions with '?'.\n"}}
Console is in 'commands' mode, prefix expressions with '?'.

[debug-adapter stderr] INFO(Python) 13:25:06 formatters: Initializing
INFO(Python) 13:25:06 formatters.rust: Initializing

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":3,"type":"event","event":"initialized"}
[DEBUG codelldb::debug_session] Debug event: 0x6000019f7518 Event: broadcaster = 0x7fabb00dd040 (lldb.target), type = 0x00000002 (modules-loaded), data = {delta-7589a50a6e9d8b41}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":4,"type":"event","event":"module","body":{"module":{"addressRange":"FFFFFFFFFFFFFFFF","id":"FFFFFFFFFFFFFFFF","name":"delta-7589a50a6e9d8b41","path":"/Users/sherubthakur/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41","symbolFilePath":"/Users/sherubthakur/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41","symbolStatus":"Symbols loaded."},"reason":"new"}}
[DEBUG codelldb::dap_codec] <-- {"seq":5,"type":"request","command":"runInTerminal","arguments":{"args":["/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped","terminal-agent","--connect=64854"],"cwd":"","kind":"integrated","title":"Rust debug client"}}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] --> {"success":true,"body":{"processId":79690},"request_seq":5,"command":"runInTerminal","type":"response","seq":3}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] --> {"command":"setExceptionBreakpoints","arguments":{"filters":["cpp_throw"]},"type":"request","seq":4}
[DEBUG codelldb::dap_codec] <-- {"seq":6,"type":"response","request_seq":4,"success":true,"command":"setExceptionBreakpoints"}
[DEBUG codelldb::debug_session] Debug event: 0x6000019dc058 Event: broadcaster = 0x7fabb00dd040 (lldb.target), type = 0x00000001 (breakpoint-changed), data = {}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] --> {"command":"configurationDone","type":"request","seq":5}

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":7,"type":"event","event":"output","body":{"category":"console","output":"Launching: /Users/sherubthakur/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41 handlers::difftastic_json::tests::test_json_conversion_change --exact --nocapture\n"}}
Launching: /Users/sherubthakur/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41 handlers::difftastic_json::tests::test_json_conversion_change --exact --nocapture

[debug-adapter stderr] [ERROR codelldb::debug_session] Connection shut down by remote side while waiting for reply to initial handshake packet

[debug-adapter stderr] [DEBUG codelldb::dap_codec] <-- {"seq":8,"type":"response","request_seq":2,"success":false,"command":"","message":"Connection shut down by remote side while waiting for reply to initial handshake packet","show_user":true}
[DEBUG codelldb::dap_codec] <-- {"seq":9,"type":"response","request_seq":5,"success":true,"command":"configurationDone"}
```
## nvim-dap logs

logs
```

[ DEBUG ] 2024-03-31T13:25:05Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1166 ]	"Starting debug adapter server executable"	{
  args = { "--liblldb", "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/lldb/lib/liblldb.dylib", "--port", "64848" },
  command = "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb"
}
[ DEBUG ] 2024-03-31T13:25:05Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1296 ]	"Debug adapter server executable started, listening on 64848"
[ DEBUG ] 2024-03-31T13:25:05Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1300 ]	"Connecting to debug adapter"	{
  executable = {
    args = { "--liblldb", "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/lldb/lib/liblldb.dylib", "--port", "64848" },
    command = "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/adapter/codelldb"
  },
  host = "127.0.0.1",
  port = 64848,
  type = "server"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1677 ]	"request"	{
  arguments = {
    adapterID = "nvim-dap",
    clientID = "neovim",
    clientName = "neovim",
    columnsStartAt1 = true,
    linesStartAt1 = true,
    locale = "en_US.UTF-8",
    pathFormat = "path",
    supportsProgressReporting = true,
    supportsRunInTerminalRequest = true,
    supportsStartDebuggingRequest = true,
    supportsVariableType = true
  },
  command = "initialize",
  seq = 1,
  type = "request"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  body = {
    exceptionBreakpointFilters = { {
        default = true,
        filter = "cpp_throw",
        label = "C++: on throw",
        supportsCondition = true
      }, {
        default = false,
        filter = "cpp_catch",
        label = "C++: on catch",
        supportsCondition = true
      } },
    supportTerminateDebuggee = true,
    supportsCancelRequest = true,
    supportsCompletionsRequest = true,
    supportsConditionalBreakpoints = true,
    supportsConfigurationDoneRequest = true,
    supportsDataBreakpoints = true,
    supportsDelayedStackTraceLoading = true,
    supportsDisassembleRequest = true,
    supportsEvaluateForHovers = true,
    supportsExceptionFilterOptions = true,
    supportsExceptionInfoRequest = true,
    supportsFunctionBreakpoints = true,
    supportsGotoTargetsRequest = true,
    supportsHitConditionalBreakpoints = true,
    supportsInstructionBreakpoints = true,
    supportsLogPoints = true,
    supportsReadMemoryRequest = true,
    supportsSetVariable = true,
    supportsSteppingGranularity = true,
    supportsWriteMemoryRequest = true
  },
  command = "initialize",
  request_seq = 1,
  seq = 1,
  success = true,
  type = "response"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1677 ]	"request"	{
  arguments = {
    args = { "handlers::difftastic_json::tests::test_json_conversion_change", "--exact", "--nocapture" },
    cwd = "/Users/<username>/Documents/open-source/delta",
    env = {
      DKLD_LIBRARY_PATH = "/nix/store/ji1wi85zhawx0nr9sr32srbmh1l1wnjb-rust-default-1.77.0/lib/rustlib/x86_64-apple-darwin/lib:/Users/<username>/Documents/open-source/delta/target/debug/deps"
    },
    name = "Rust debug client",
    program = "/Users/<username>/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41",
    request = "launch",
    stopOnEntry = false,
    type = "codelldb"
  },
  command = "launch",
  seq = 2,
  type = "request"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  body = {
    category = "console",
    output = "Console is in 'commands' mode, prefix expressions with '?'.\n"
  },
  event = "output",
  seq = 2,
  type = "event"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  event = "initialized",
  seq = 3,
  type = "event"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  body = {
    module = {
      addressRange = "FFFFFFFFFFFFFFFF",
      id = "FFFFFFFFFFFFFFFF",
      name = "delta-7589a50a6e9d8b41",
      path = "/Users/<username>/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41",
      symbolFilePath = "/Users/<username>/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41",
      symbolStatus = "Symbols loaded."
    },
    reason = "new"
  },
  event = "module",
  seq = 4,
  type = "event"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  arguments = {
    args = { "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped", "terminal-agent", "--connect=64854" },
    cwd = "",
    kind = "integrated",
    title = "Rust debug client"
  },
  command = "runInTerminal",
  seq = 5,
  type = "request"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:208 ]	"run_in_terminal"	{
  args = { "/nix/store/lj2i35alw97hl2gk29llw8xf59866asg-vscode-extension-vadimcn-vscode-lldb-1.10.0/share/vscode/extensions/vadimcn.vscode-lldb/adapter/.codelldb-wrapped", "terminal-agent", "--connect=64854" },
  cwd = "",
  kind = "integrated",
  title = "Rust debug client"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1707 ]	"response"	{
  body = {
    processId = 79690
  },
  command = "runInTerminal",
  request_seq = 5,
  seq = 3,
  success = true,
  type = "response"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1677 ]	"request"	{
  arguments = {
    filters = { "cpp_throw" }
  },
  command = "setExceptionBreakpoints",
  seq = 4,
  type = "request"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  command = "setExceptionBreakpoints",
  request_seq = 4,
  seq = 6,
  success = true,
  type = "response"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:1677 ]	"request"	{
  command = "configurationDone",
  seq = 5,
  type = "request"
}
[ DEBUG ] 2024-03-31T13:25:06Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  body = {
    category = "console",
    output = "Launching: /Users/<username>/Documents/open-source/delta/target/debug/deps/delta-7589a50a6e9d8b41 handlers::difftastic_json::tests::test_json_conversion_change --exact --nocapture\n"
  },
  event = "output",
  seq = 7,
  type = "event"
}
[ DEBUG ] 2024-03-31T13:25:07Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  command = "",
  message = "Connection shut down by remote side while waiting for reply to initial handshake packet",
  request_seq = 2,
  seq = 8,
  show_user = true,
  success = false,
  type = "response"
}
[ DEBUG ] 2024-03-31T13:25:07Z+0530 ] ...pack/myNeovimPackages/start/nvim-dap/lua/dap/session.lua:951 ]	1	{
  command = "configurationDone",
  request_seq = 5,
  seq = 9,
  success = true,
  type = "response"
}
```
