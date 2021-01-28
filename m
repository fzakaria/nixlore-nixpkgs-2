From: "ingenieroariel" <ingenieroariel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.apache-airflow: 1.10.5 -> 1.10.14
Date: Thu, 28 Jan 2021 15:30:42 +0000
Message-ID: <106696.c769165510@nixpkgs.nixlore.dev>
In-Reply-To: <106696@nixpkgs.nixlore.dev>
References: <106696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106696#issuecomment-769165510
X-GitHub-Login: ingenieroariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt thanks for clearing up my confusion.

@drewrisinger I had to add this commit for it to build in OSX: https://github.com/piensa/nixpkgs/commit/fa9fc16aca8d44689fa6f6739aea5e3abfa7c067

I used this shell.nix to try things out:
```
let
  pkgs = import (fetchTarball "https://github.com/piensa/nixpkgs/archive/dr-pr-update-airflow.tar.gz") {};
in pkgs.stdenv.mkDerivation rec {
  name = "composer";
  src = ./.;
  buildInputs = with pkgs; [
    apache-airflow
  ];
}
```
Once it built, I created a sample dag, by creating a dags subfolder within it and this file in there `simple.py:`
```
from __future__ import print_function

import datetime

from airflow import models
from airflow.operators import bash_operator
from airflow.operators import python_operator


default_dag_args = {
    # The start_date describes when a DAG is valid / can be run. Set this to a
    # fixed point in time rather than dynamically, since it is evaluated every
    # time a DAG is parsed. See:
    # https://airflow.apache.org/faq.html#what-s-the-deal-with-start-date
    'start_date': datetime.datetime(2021, 1, 18),
}

# Define a DAG (directed acyclic graph) of tasks.
# Any task you create within the context manager is automatically added to the
# DAG object.
with models.DAG(
        'daily_hello_world',
        schedule_interval=datetime.timedelta(days=1),
        default_args=default_dag_args) as dag:
    def greeting():
        import logging
        logging.info('Hello World!')

    # An instance of an operator is called a task. In this case, the
    # hello_python task calls the "greeting" Python function.
    hello_python = python_operator.PythonOperator(
        task_id='hola',
        python_callable=greeting)

    # Likewise, the goodbye_bash task calls a Bash script.
    goodbye_bash = bash_operator.BashOperator(
        task_id='chao',
        bash_command='echo Goodbye.')

    # Define the order in which the tasks complete by using the >> and <<
    # operators. In this example, hello_python executes before goodbye_bash.
    hello_python >> goodbye_bash
```
With that, I set the airflow home to the folder where I had the checkout (not a great practice, but works for this test):
`export AIRFLOW_HOME="$(pwd)"`
and created the sqlite database needed before starting airflow:

`airflow db init`

This creates a few files, but one of them has a value that does not work with the Werkzeug version in this PR, see: https://github.com/apache/airflow/pull/11873/

so we need to manually change the following in the generated airflow.cfg:
```
# Set samesite policy on session cookie
cookie_samesite = Lax
```
and then run the webserver and navigated to localhost:8080 to find this:
![image](https://user-images.githubusercontent.com/54999/106159584-f32da700-6152-11eb-967d-d3d0f67000ad.png)

In order for the sample task to actually run, we need to run `airflow scheduler` on a new terminal and using the same folder / env vars.

Then we can trigger the task manually on the UI:
![image](https://user-images.githubusercontent.com/54999/106160270-a4344180-6153-11eb-9546-68d7fb414c3b.png)

and wait for evidence on the scheduler output that the task is running:
![image](https://user-images.githubusercontent.com/54999/106160454-d645a380-6153-11eb-8102-510c142a3d03.png)

Functionality wise, and with some small modifications this PR looks good to me.
