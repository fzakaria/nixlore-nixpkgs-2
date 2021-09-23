From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-functions-core-tools unable to interface with azure
Date: Thu, 23 Sep 2021 20:51:39 +0000
Message-ID: <139102.c926144181@nixpkgs.nixlore.dev>
In-Reply-To: <139102@nixpkgs.nixlore.dev>
References: <139102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139102#issuecomment-926144181
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bluescreen303 Executing `CLI_DEBUG=1 func azure functionapp fetch-app-settings foobar` displays the following error: 
```bash
Unable to fetch access token from az CLI
System.ComponentModel.Win32Exception (2): No such file or directory
   at System.Diagnostics.Process.ForkAndExecProcess(String filename, String[] argv, String[] envp, String cwd, Boolean redirectStdin, Boolean redirectStdout, Boolean redirectStderr, Boolean setCredentials, UInt32 userId, UInt32 groupId, UInt32[] groups, Int32& stdinFd, Int32& stdoutFd, Int32& stderrFd, Boolean usesTerminal, Boolean throwOnNoExec)
   at System.Diagnostics.Process.StartCore(ProcessStartInfo startInfo)
   at System.Diagnostics.Process.Start()
   at System.Diagnostics.Process.Start(ProcessStartInfo startInfo)
   at Azure.Functions.Cli.Common.CommandChecker.CheckExitCode(String fileName, String args, Int32 expectedExitCode) in D:\a\1\s\src\Azure.Functions.Cli\Common\CommandChecker.cs:line 40
   at Azure.Functions.Cli.Common.CommandChecker.CommandExists(String command) in D:\a\1\s\src\Azure.Functions.Cli\Common\CommandChecker.cs:line 14
   at Azure.Functions.Cli.Actions.AzureActions.BaseAzureAction.TryGetAzPowerShellToken() in D:\a\1\s\src\Azure.Functions.Cli\Actions\AzureActions\BaseAzureAction.cs:line 195
   at Azure.Functions.Cli.Actions.AzureActions.BaseAzureAction.GetAccessToken() in D:\a\1\s\src\Azure.Functions.Cli\Actions\AzureActions\BaseAzureAction.cs:line 132
   at Azure.Functions.Cli.Actions.AzureActions.BaseAzureAction.Initialize() in D:\a\1\s\src\Azure.Functions.Cli\Actions\AzureActions\BaseAzureAction.cs:line 88
   at Azure.Functions.Cli.ConsoleApp.RunAsync[T](String[] args, IContainer container) in D:\a\1\s\src\Azure.Functions.Cli\ConsoleApp.cs:line 64
   ```
   
Just want to confirm you are getting the same error when debugging. I'm not entirely sure whats causing that, if you have any ideas let me know but I am looking into it.
