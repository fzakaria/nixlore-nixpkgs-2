From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: 3.11.2 -> 3.11.3
Date: Mon, 20 Sep 2021 07:35:38 +0000
Message-ID: <138616.c922695403@nixpkgs.nixlore.dev>
In-Reply-To: <138616@nixpkgs.nixlore.dev>
References: <138616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138616#issuecomment-922695403
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

VM test seems to be failing with:
~~~
vm-test-run-moodle> machine # [   51.560464] moodle-init-start[1227]: Error code: ddlexecuteerror !!
vm-test-run-moodle> machine # [   51.561417] moodle-init-start[1227]: !! Stack trace: * line 492 of /lib/dml/moodle_database.php: ddl_change_structure_exception thrown
vm-test-run-moodle> machine # [   51.562966] moodle-init-start[1227]: * line 1098 of /lib/dml/mysqli_native_moodle_database.php: call to moodle_database-&gt;query_end()
vm-test-run-moodle> machine # [   51.564533] moodle-init-start[1227]: * line 77 of /lib/ddl/database_manager.php: call to mysqli_native_moodle_database-&gt;change_database_structure()
vm-test-run-moodle> machine # [   51.566237] moodle-init-start[1227]: * line 427 of /lib/ddl/database_manager.php: call to database_manager-&gt;execute_sql_arr()
vm-test-run-moodle> machine # [   51.567760] moodle-init-start[1227]: * line 372 of /lib/ddl/database_manager.php: call to database_manager-&gt;install_from_xmldb_structure()
vm-test-run-moodle> machine # [   51.569420] moodle-init-start[1227]: * line 1802 of /lib/upgradelib.php: call to database_manager-&gt;install_from_xmldb_file()
vm-test-run-moodle> machine # [   51.570921] moodle-init-start[1227]: * line 479 of /lib/installlib.php: call to install_core()
vm-test-run-moodle> machine # [   51.572119] moodle-init-start[1227]: * line 186 of /admin/cli/install_database.php: call to install_cli_database()
vm-test-run-moodle> machine # [   51.573503] moodle-init-start[1227]:  !!
